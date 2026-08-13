# frozen_string_literal: true

module WorkloadPaths
  class Path4827
    INDEX = 4827
    MODEL_OFFSETS = [128, 182, 9, 152, 75, 168, 21, 22, 154, 187, 26].freeze
    SALT = 98616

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
