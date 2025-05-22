class TodosController < ApplicationController
  before_action :track_visits
  before_action :set_greeting
  before_action :set_todo, only: %i[ show edit update destroy ]

  def index
    @todos = Todo.all
  end

  def show
  end

  def new
    @todo = Todo.new
  end

  def edit
  end

  def create
    @todo = Todo.new(todo_params)

    respond_to do |format|
      if @todo.save
        format.html { redirect_to @todo, notice: "Todo was successfully created." }
        format.json { render :show, status: :created, location: @todo }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @todo.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @todo.update(todo_params)
        format.html { redirect_to @todo, notice: "Todo was successfully updated." }
        format.json { render :show, status: :ok, location: @todo }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @todo.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @todo.destroy!

    respond_to do |format|
      format.html { redirect_to todos_path, status: :see_other, notice: "Todo was successfully destroyed." }
      format.json { head :no_content }
    end 
  end

  private
    def set_todo
      @todo = Todo.find(params.require(:id))
    end

    def todo_params
      params.require(:todo).permit(:title, :description, :status)
    end


    def track_visits
      
      @time_of_last_completed_visit = session[:last_visited].is_a?(String) ? Time.parse(session[:last_visited]) : session[:last_visited]


      # Update overall site visit count
      session[:total_visit_count] ||= 0
      session[:total_visit_count] += 1
      @total_visit_count = session[:total_visit_count] # Assign to @total_visit_count

      # Track visits per specific page
      session[:page_visits] ||= {} # Initialize hash for page specific visits
      current_page_path = request.path # Get the path of the current page
      session[:page_visits][current_page_path] ||= 0 # Initialize count for this page if not set
      session[:page_visits][current_page_path] += 1 # Increment count for this page
      @current_page_visit_count = session[:page_visits][current_page_path] # Make available to view
    end

  
    def set_greeting
      current_hour = Time.current.hour
      @greeting = case current_hour
                  when 5..11 then "Good morning!"
                  when 12..16 then "Good afternoon!"
                  when 17..20 then "Good evening!"
                  else "Good night!" 
                  end
    end
end
