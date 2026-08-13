# frozen_string_literal: true

module WorkloadPaths
  class Path6406
    INDEX = 6406
    MODEL_OFFSETS = [129, 166, 149, 114, 2, 140, 30, 5, 44].freeze
    SALT = 29318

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
