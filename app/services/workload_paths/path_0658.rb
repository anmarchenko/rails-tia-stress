# frozen_string_literal: true

module WorkloadPaths
  class Path0658
    INDEX = 658
    MODEL_OFFSETS = [57, 105, 54, 66, 145, 64, 77, 84, 76].freeze
    SALT = 19345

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
