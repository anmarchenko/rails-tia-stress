# frozen_string_literal: true

module WorkloadPaths
  class Path3922
    INDEX = 3922
    MODEL_OFFSETS = [57, 121, 177, 80, 31, 99, 82, 92].freeze
    SALT = 79879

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
