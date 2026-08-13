# frozen_string_literal: true

module WorkloadPaths
  class Path3257
    INDEX = 3257
    MODEL_OFFSETS = [160, 173, 145, 174, 36, 67, 56].freeze
    SALT = 13922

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
