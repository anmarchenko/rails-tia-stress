# frozen_string_literal: true

module WorkloadPaths
  class Path2200
    INDEX = 2200
    MODEL_OFFSETS = [137, 56, 199, 6, 19, 31, 21, 20, 165].freeze
    SALT = 73391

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
