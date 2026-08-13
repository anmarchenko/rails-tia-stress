# frozen_string_literal: true

module WorkloadPaths
  class Path4908
    INDEX = 4908
    MODEL_OFFSETS = [19, 170, 74, 23, 2, 107, 149, 61, 29].freeze
    SALT = 14378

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
