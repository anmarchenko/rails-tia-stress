# frozen_string_literal: true

module WorkloadPaths
  class Path4663
    INDEX = 4663
    MODEL_OFFSETS = [56, 29, 62, 135, 46, 107, 64, 109, 152, 110, 139].freeze
    SALT = 15130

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
