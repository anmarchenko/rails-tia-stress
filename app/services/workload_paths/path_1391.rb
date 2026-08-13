# frozen_string_literal: true

module WorkloadPaths
  class Path1391
    INDEX = 1391
    MODEL_OFFSETS = [25, 67, 116, 175, 190, 34, 137, 129, 86, 90, 50].freeze
    SALT = 92794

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
