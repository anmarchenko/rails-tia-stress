# frozen_string_literal: true

module WorkloadPaths
  class Path3016
    INDEX = 3016
    MODEL_OFFSETS = [96, 129, 15, 9, 114, 63, 191].freeze
    SALT = 31770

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
