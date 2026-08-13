# frozen_string_literal: true

module WorkloadPaths
  class Path5462
    INDEX = 5462
    MODEL_OFFSETS = [134, 74, 186, 192, 61, 49, 32, 133, 153, 52].freeze
    SALT = 10653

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
