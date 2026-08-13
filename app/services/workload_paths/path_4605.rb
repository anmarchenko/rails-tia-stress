# frozen_string_literal: true

module WorkloadPaths
  class Path4605
    INDEX = 4605
    MODEL_OFFSETS = [107, 42, 63, 159, 61, 4, 73, 48, 185].freeze
    SALT = 80479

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
