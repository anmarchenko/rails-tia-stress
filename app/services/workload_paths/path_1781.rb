# frozen_string_literal: true

module WorkloadPaths
  class Path1781
    INDEX = 1781
    MODEL_OFFSETS = [47, 199, 51, 180, 81, 48, 139, 122].freeze
    SALT = 24867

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
