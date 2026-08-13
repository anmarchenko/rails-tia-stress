# frozen_string_literal: true

module WorkloadPaths
  class Path0830
    INDEX = 830
    MODEL_OFFSETS = [29, 191, 174, 163, 192, 16, 126, 158, 178].freeze
    SALT = 49410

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
