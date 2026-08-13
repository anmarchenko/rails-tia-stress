# frozen_string_literal: true

module WorkloadPaths
  class Path2570
    INDEX = 2570
    MODEL_OFFSETS = [164, 97, 158, 112, 169, 157, 145, 106, 178, 7, 193, 177].freeze
    SALT = 18024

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
