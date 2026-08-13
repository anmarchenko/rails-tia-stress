# frozen_string_literal: true

module WorkloadPaths
  class Path4065
    INDEX = 4065
    MODEL_OFFSETS = [31, 199, 88, 64, 94, 100, 69, 76, 161, 40, 170].freeze
    SALT = 64861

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
