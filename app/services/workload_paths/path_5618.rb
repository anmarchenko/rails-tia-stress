# frozen_string_literal: true

module WorkloadPaths
  class Path5618
    INDEX = 5618
    MODEL_OFFSETS = [27, 89, 24, 120, 157, 17, 198, 196, 160, 49, 81, 138].freeze
    SALT = 22219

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
