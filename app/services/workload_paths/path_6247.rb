# frozen_string_literal: true

module WorkloadPaths
  class Path6247
    INDEX = 6247
    MODEL_OFFSETS = [100, 155, 195, 46, 158, 172, 58, 118, 41, 192, 182, 126].freeze
    SALT = 48631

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
