# frozen_string_literal: true

module WorkloadPaths
  class Path2802
    INDEX = 2802
    MODEL_OFFSETS = [78, 194, 45, 22, 80, 84, 145, 122, 100, 92, 1].freeze
    SALT = 66949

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
