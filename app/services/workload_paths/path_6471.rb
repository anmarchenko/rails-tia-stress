# frozen_string_literal: true

module WorkloadPaths
  class Path6471
    INDEX = 6471
    MODEL_OFFSETS = [116, 3, 112, 70, 146].freeze
    SALT = 96774

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
