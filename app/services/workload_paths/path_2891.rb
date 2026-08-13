# frozen_string_literal: true

module WorkloadPaths
  class Path2891
    INDEX = 2891
    MODEL_OFFSETS = [12, 1, 10, 166, 37, 90, 154, 129, 38, 100].freeze
    SALT = 45798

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
