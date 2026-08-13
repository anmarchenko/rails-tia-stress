# frozen_string_literal: true

module WorkloadPaths
  class Path5971
    INDEX = 5971
    MODEL_OFFSETS = [136, 139, 170, 8, 100, 185, 126, 77, 16, 24, 120].freeze
    SALT = 23981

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
