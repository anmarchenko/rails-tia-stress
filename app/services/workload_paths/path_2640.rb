# frozen_string_literal: true

module WorkloadPaths
  class Path2640
    INDEX = 2640
    MODEL_OFFSETS = [42, 25, 165, 55, 47, 133, 39, 191, 20, 139, 179, 125].freeze
    SALT = 62004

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
