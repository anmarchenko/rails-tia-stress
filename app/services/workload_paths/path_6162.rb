# frozen_string_literal: true

module WorkloadPaths
  class Path6162
    INDEX = 6162
    MODEL_OFFSETS = [172, 95, 5, 184, 161].freeze
    SALT = 25582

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
