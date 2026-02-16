require 'benchmark'

class BlogsController < ApplicationController
  before_action :authenticate_user!, except: %i[ index show published unpublished ]
  before_action :set_blog, only: %i[ show edit update destroy ]

  # GET /blogs or /blogs.json
  def index
    time = Benchmark.measure do
      @blogs = Blog.published.includes(:comments).to_a
    end

    Rails.logger.info "Benchmark Time: #{time.real}"
    render json: @blogs
  end

  # GET /blogs/1 or /blogs/1.json
  def show
    render json: @blog
  end

  # GET /blogs/new
  def new
    @blog = current_user.blogs.new
  end

  # GET /blogs/1/edit
  def edit
  end

  def published
    time = Benchmark.measure do
      @blogs = Blog.published.includes(:comments).to_a
    end

    Rails.logger.info "Benchmark Time (Published): #{time.real}"
    render json: @blogs
  end

  def unpublished
    time = Benchmark.measure do
      @blogs = Blog.where(published: false).includes(:comments).to_a
    end

    Rails.logger.info "Benchmark Time (Unpublished): #{time.real}"
    render json: @blogs
  end


  # POST /blogs or /blogs.json
  def create
    @blog = current_user.blogs.new(blog_params)

    respond_to do |format|
      if @blog.save
        format.html { redirect_to @blog, notice: "Blog was successfully created." }
        format.json { render json: @blog, status: :created, location: @blog }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @blog.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /blogs/1 or /blogs/1.json
  def update
    respond_to do |format|
      if @blog.update(blog_params)
        format.html { redirect_to @blog, notice: "Blog was successfully updated.", status: :see_other }
        format.json { render json: @blog, status: :ok, location: @blog }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @blog.errors, status: :unprocessable_entity }
      end
    end
  end

  def publish
    @blog = Blog.find(params[:id])

    respond_to do |format|
      if PublishBlogService.new(@blog).call
        format.html { redirect_to @blog, notice: "Published" }
        format.json { render json: @blog, status: :ok }
      else
        format.html { redirect_to @blog, alert: "Already published" }
        format.json { render json: { error: "Already published" }, status: :unprocessable_entity }
      end
    end
  end


  # DELETE /blogs/1 or /blogs/1.json
  def destroy
    @blog.destroy!

    respond_to do |format|
      format.html { redirect_to blogs_path, notice: "Blog was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_blog
      @blog = Blog.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def blog_params
      params.require(:blog).permit(:title, :body, :published)
    end
end