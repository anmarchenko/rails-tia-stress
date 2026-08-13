# frozen_string_literal: true

module WorkloadPaths
  class Path3955
    INDEX = 3955
    MODEL_OFFSETS = [149, 154, 85, 56, 162, 58, 159, 191].freeze
    SALT = 11929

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
