module KmapsEngine
  module PersonExtensions
    extend ActiveSupport::Concern
    
    included do
      has_many :captions, foreign_key: 'author_id'
      has_and_belongs_to_many :descriptions, join_table: 'authors_descriptions', foreign_key: 'author_id'
      has_and_belongs_to_many :notes, join_table: 'authors_notes', foreign_key: 'author_id'
      has_many :summaries, foreign_key: 'author_id'
    end
    
    def authorship_count
      self.captions.count + self.descriptions.count + self.notes.count + self.summaries.count + self.definitions.count
    end
    
    class_methods do
    end
  end
end
