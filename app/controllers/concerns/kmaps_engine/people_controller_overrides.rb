module KmapsEngine
  module PeopleControllerOverrides
    # GET /people/1/user/edit
    def edit
      super
      @collections = Collection.order(:name)
    end
    
    def update
      @user = @person.user
      update_collections(params[:associated_options]) if !@user.nil?
      super
    end
    
    protected
    
    def update_collections(user_collections)
      if user_collections.nil?
        new_collections = []
      else
        new_collections = user_collections.collect {|c| c.to_i}
      end
      already_assigned_collections = @user.collections.collect {|c| c.id}

      collections_to_create = new_collections - already_assigned_collections
      collections_to_create.each { |collection_id| Collection.find(collection_id).users << @user }

      collections_to_delete = already_assigned_collections - new_collections
      collections_to_delete.each {|collection_id| Collection.find(collection_id).users.delete(@user)}
    end
  end
end
