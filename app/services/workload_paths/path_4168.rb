# frozen_string_literal: true

module WorkloadPaths
  class Path4168
    INDEX = 4168
    MODEL_OFFSETS = [181, 145, 44, 174, 53, 116, 119, 77, 167, 85, 22].freeze
    SALT = 99721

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
