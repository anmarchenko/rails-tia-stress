# frozen_string_literal: true

module WorkloadPaths
  class Path2003
    INDEX = 2003
    MODEL_OFFSETS = [27, 48, 157, 198, 118, 2, 25, 22, 119, 36].freeze
    SALT = 11259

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
