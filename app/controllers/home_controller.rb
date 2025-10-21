# app/controllers/home_controller.rb

class HomeController < ApplicationController
  # Runs before the index action to ensure all posts are fetched.
  before_action :set_posts, only: [ :index ]

  # Renders the main feed: app/views/home/index.html.erb
  def index
    # @posts is now set by set_posts, which fetches from the database.
  end

  # NEW ACTION: Renders the post creation form
  def new
    # We initialize a new Post object for the form helper to use
    @post = Post.new
  end

  # CREATE ACTION: Receives the submitted form data and saves it to the database
  def create
    @post = Post.new(post_params)

    # Setting temporary mock values that the form doesn't provide yet
    @post.score = 0
    @post.comments_count = 0
    @post.author = "User_#{SecureRandom.hex(4)}" # Placeholder for logged-in user

    if @post.save
      # Redirects the user back to the homepage and sets a success message.
      redirect_to root_path, notice: "Post created successfully and saved to the database!"
    else
      # If saving failed, re-render the form.
      render :new, status: :unprocessable_entity
    end
  end

  private

  # Fetches all posts from the database.
  def set_posts
    # Attempt to fetch all posts from the database (Active Record Model)
    # The 'order' clause ensures the newest posts appear at the top
    @posts = Post.all.order(created_at: :desc)

  rescue NameError
    # Fallback to mock data if the Post model hasn't been created yet (before 'rails db:migrate')
    @posts = [
      { title: "Trick XOR Treat", community: "Programmer Humor", author: "wizardbeard", score: 730, comments_count: 39, time_ago: "2 days ago" },
      { title: "Time heals everything", community: "Programmer Humor", author: "cm0002", score: 514, comments_count: 34, time_ago: "12 hours ago" }
    ]
  end

  # Strong Parameters: Defines which fields are safe to use from the form submission.
  def post_params
    params.require(:post).permit(:title, :community, :content)
  end
end
