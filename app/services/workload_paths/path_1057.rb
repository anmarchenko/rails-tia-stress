# frozen_string_literal: true

module WorkloadPaths
  class Path1057
    INDEX = 1057
    MODEL_OFFSETS = [56, 125, 2, 18, 186, 153, 137, 122, 175].freeze
    SALT = 82922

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
