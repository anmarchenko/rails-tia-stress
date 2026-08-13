# frozen_string_literal: true

module WorkloadPaths
  class Path1803
    INDEX = 1803
    MODEL_OFFSETS = [29, 148, 149, 27, 46, 187, 39, 199, 2].freeze
    SALT = 21369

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
