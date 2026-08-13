# frozen_string_literal: true

module WorkloadPaths
  class Path4900
    INDEX = 4900
    MODEL_OFFSETS = [106, 152, 170, 59, 77, 137, 94, 99, 83].freeze
    SALT = 49274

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
