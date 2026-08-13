# frozen_string_literal: true

module WorkloadPaths
  class Path2490
    INDEX = 2490
    MODEL_OFFSETS = [56, 89, 185, 112, 169, 5, 39].freeze
    SALT = 54021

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
