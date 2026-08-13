# frozen_string_literal: true

module WorkloadPaths
  class Path0468
    INDEX = 468
    MODEL_OFFSETS = [30, 24, 27, 153, 67, 167, 148, 44, 117, 90, 97].freeze
    SALT = 13204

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
