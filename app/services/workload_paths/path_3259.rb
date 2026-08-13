# frozen_string_literal: true

module WorkloadPaths
  class Path3259
    INDEX = 3259
    MODEL_OFFSETS = [102, 25, 131, 116, 118, 22, 96, 111, 122, 34, 58].freeze
    SALT = 48941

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
