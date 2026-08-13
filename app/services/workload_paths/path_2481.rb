# frozen_string_literal: true

module WorkloadPaths
  class Path2481
    INDEX = 2481
    MODEL_OFFSETS = [53, 80, 100, 167, 193].freeze
    SALT = 43742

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
