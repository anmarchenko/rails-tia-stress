# frozen_string_literal: true

module WorkloadPaths
  class Path3977
    INDEX = 3977
    MODEL_OFFSETS = [79, 141, 100, 24, 166, 176, 71, 175, 158, 9].freeze
    SALT = 41124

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
