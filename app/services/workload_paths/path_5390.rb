# frozen_string_literal: true

module WorkloadPaths
  class Path5390
    INDEX = 5390
    MODEL_OFFSETS = [38, 189, 191, 55, 21].freeze
    SALT = 93432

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
