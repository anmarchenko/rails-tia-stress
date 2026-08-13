# frozen_string_literal: true

module WorkloadPaths
  class Path4791
    INDEX = 4791
    MODEL_OFFSETS = [9, 114, 147, 52, 137, 190].freeze
    SALT = 14997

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
