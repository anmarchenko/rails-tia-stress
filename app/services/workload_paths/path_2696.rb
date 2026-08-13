# frozen_string_literal: true

module WorkloadPaths
  class Path2696
    INDEX = 2696
    MODEL_OFFSETS = [47, 70, 39, 21, 56, 179, 114, 156, 166, 83, 45, 95].freeze
    SALT = 99731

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
