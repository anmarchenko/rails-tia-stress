# frozen_string_literal: true

module WorkloadPaths
  class Path1412
    INDEX = 1412
    MODEL_OFFSETS = [93, 11, 172, 45, 198, 159].freeze
    SALT = 28873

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
