# frozen_string_literal: true

module WorkloadPaths
  class Path5054
    INDEX = 5054
    MODEL_OFFSETS = [118, 40, 95, 188, 56, 139, 72, 182, 116, 53, 181, 70].freeze
    SALT = 49666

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
