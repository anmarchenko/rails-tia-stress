# frozen_string_literal: true

module WorkloadPaths
  class Path3278
    INDEX = 3278
    MODEL_OFFSETS = [18, 86, 122, 19, 77].freeze
    SALT = 68296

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
