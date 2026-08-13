# frozen_string_literal: true

module WorkloadPaths
  class Path6341
    INDEX = 6341
    MODEL_OFFSETS = [12, 98, 140, 192, 166].freeze
    SALT = 34174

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
