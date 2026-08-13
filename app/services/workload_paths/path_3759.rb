# frozen_string_literal: true

module WorkloadPaths
  class Path3759
    INDEX = 3759
    MODEL_OFFSETS = [137, 92, 89, 99, 10, 31, 181, 158, 56, 154, 16, 54].freeze
    SALT = 53272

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
