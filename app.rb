require 'sinatra'
require_relative 'story'

# serve static files from public/ by default
set :public_folder, File.dirname(__FILE__) + '/public'

get '/' do
  @scenes = SCENES
  erb :index
end

# show individual scene by numeric index
get '/scene/:i' do
  i = params[:i].to_i
  @scene = SCENES[i]
  halt 404, "Scene not found" unless @scene

  # if the scene is a choice, we need to compute next indices for each target
  if @scene[:type] == 'choice'
    # map the provided target ids to their indices in SCENES
    @scene[:choices_with_index] = @scene[:choices].map do |c|
      target_id = c[:target]
      idx = SCENES.index { |s| s[:id] == target_id }
      { text: c[:text], index: idx }
    end
  end

  erb :scene
end
