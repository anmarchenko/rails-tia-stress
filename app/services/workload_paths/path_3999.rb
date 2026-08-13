# frozen_string_literal: true

module WorkloadPaths
  class Path3999
    INDEX = 3999
    MODEL_OFFSETS = [134, 128, 27, 144, 63, 198, 168, 48].freeze
    SALT = 91984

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
