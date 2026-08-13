# frozen_string_literal: true

module WorkloadPaths
  class Path1052
    INDEX = 1052
    MODEL_OFFSETS = [135, 157, 130, 152, 51, 105, 43, 145].freeze
    SALT = 10455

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
