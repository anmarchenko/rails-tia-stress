# frozen_string_literal: true

module WorkloadPaths
  class Path6831
    INDEX = 6831
    MODEL_OFFSETS = [149, 143, 30, 105, 136, 165].freeze
    SALT = 45285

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
