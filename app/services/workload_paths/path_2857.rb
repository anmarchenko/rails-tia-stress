# frozen_string_literal: true

module WorkloadPaths
  class Path2857
    INDEX = 2857
    MODEL_OFFSETS = [55, 12, 0, 139, 56, 168, 10, 9, 122, 77, 7, 158].freeze
    SALT = 72248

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
