# frozen_string_literal: true

module WorkloadPaths
  class Path4251
    INDEX = 4251
    MODEL_OFFSETS = [169, 41, 145, 97, 128, 50].freeze
    SALT = 61816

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
