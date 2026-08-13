# frozen_string_literal: true

module WorkloadPaths
  class Path2810
    INDEX = 2810
    MODEL_OFFSETS = [81, 58, 75, 9, 27, 100, 33, 188, 45].freeze
    SALT = 89305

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
