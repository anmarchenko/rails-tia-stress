# frozen_string_literal: true

module WorkloadPaths
  class Path1212
    INDEX = 1212
    MODEL_OFFSETS = [106, 21, 174, 183, 85, 5, 11, 8, 20, 96].freeze
    SALT = 58847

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
