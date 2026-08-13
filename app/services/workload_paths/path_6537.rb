# frozen_string_literal: true

module WorkloadPaths
  class Path6537
    INDEX = 6537
    MODEL_OFFSETS = [3, 151, 128, 136, 17, 183].freeze
    SALT = 33093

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
